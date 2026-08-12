{%- set fruits = ["Apple", "Banana", "Cherry", "Mango", "Orange"] -%}

{% for i in fruits %}

    {% if i != "Apple" %}

        {{ i }}

    {%else%}

        I hate {{ i }}

    {%endif%}

{% endfor %}
