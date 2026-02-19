{% macro get_vendor_name(vendor_id) -%}

case
    when {{ vendor_id }} = 1 then 'Creative Mobile Technology'
    when {{ vendor_id }} = 2 then 'Verifone Inc'
    else 'Unknown Vendor'
end

{% endmacro %}
