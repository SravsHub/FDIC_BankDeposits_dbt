
{% macro log_dbt_test_results(results) %}

    {% if execute %}

        {% for result in results %}

            {% if result.node.resource_type == 'test' %}

                {# Capture test details #}

                {% set test_name = result.node.name %}
                {% set test_status = result.status | upper %}
                {% set failure_count = result.failures if result.failures is not none else 0 %}
                {% set execution_time = result.execution_time %}

                {# Extract associated model name #}

                {% set model_id = none %}

                {% for dependency in result.node.depends_on.nodes %}
                    {% if dependency.startswith('model.') %}
                        {% set model_id = dependency %}
                    {% endif %}
                {% endfor %}

                {% set model_name = model_id.split('.')[-1] if model_id is not none else 'UNKNOWN' %}

                {# Insert execution details into log table #}

                {% set insert_query %}

                    INSERT INTO BANKING_DBT.BANKING_MART.DBT_TEST_EXECUTION_LOG
                    (
                        TEST_NAME,
                        MODEL_NAME,
                        TEST_STATUS,
                        FAILURE_COUNT,
                        EXECUTION_TIME
                    )
                    VALUES
                    (
                        '{{ test_name | replace("'", "''") }}',
                        '{{ model_name | replace("'", "''") }}',
                        '{{ test_status }}',
                        {{ failure_count }},
                        {{ execution_time }}
                    )

                {% endset %}

                {% do run_query(insert_query) %}

            {% endif %}

        {% endfor %}

    {% endif %}

{% endmacro %}