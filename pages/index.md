---
title: Is the TTC subway getting worse?
---

# Is the TTC subway getting worse?

Eight years of TTC subway delay logs (Jan 2018 to Oct 2025), about 160,000 incidents. Short answer: yes. 2024 lost 61% more minutes than 2019, and the biggest growth came from security incidents and people on the tracks, not from the trains themselves.

{% dropdown
    id="line"
    data="/queries/delays"
    value_column="line"
    title="Subway line"
    multiple=true
/%}

## The headline

{% row %}
{% big_value data="/queries/delays" value="sum(min_delay)" title="Minutes lost, 2019" where="year = 2019" filters=["line"] /%}
{% big_value data="/queries/delays" value="sum(min_delay)" title="Minutes lost, 2024" where="year = 2024" filters=["line"] /%}
{% big_value data="/queries/delays" value="count(*)" title="Delays, 2024" where="year = 2024" filters=["line"] /%}
{% big_value data="/queries/delays" value="avg(min_delay)" title="Avg minutes per delay, 2024" where="year = 2024" filters=["line"] /%}
{% /row %}

{% bar_chart
    data="/queries/delays"
    x="year"
    y="sum(min_delay)"
    title="Minutes lost per year"
    subtitle="2025 covers January to October only"
    filters=["line"]
/%}

## It's not the trains

In 2019, security incidents and people at track level caused 20% of minutes lost. In 2024 it was 34%. Train equipment fell from 12% to 8%.

{% bar_chart
    data="/queries/delays"
    x="year"
    y="sum(min_delay)"
    series="category"
    title="Minutes lost by cause category"
    filters=["line"]
/%}

{% table data="/queries/causes_2024" title="Top causes in 2024" /%}

## Where and when

{% horizontal_bar_chart
    data="/queries/stations_2024"
    x="station"
    y="sum(minutes_lost)"
    title="Stations with the most minutes lost, 2024"
/%}

{% bar_chart
    data="/queries/delays"
    x="hour"
    y="count(*)"
    where="year = 2024"
    title="Delays by hour of day, 2024"
    subtitle="Peaks at the 8am rush"
    filters=["line"]
/%}

{% line_chart
    data="/queries/delays"
    x="month"
    y="sum(min_delay)"
    series="line"
    title="Minutes lost by month and line"
    filters=["line"]
/%}

## Is 2025 better?

A little. January to October 2025 lost 58,109 minutes, down 6% from 61,684 in the same months of 2024. Still far above the 38,608 of January to October 2019.

---

Source: City of Toronto Open Data, TTC Subway Delay Data (Jan 2018 to Oct 2025), Open Government Licence – Toronto. Delays with zero minutes lost are excluded. Built with Evidence by Abrar Murad.
