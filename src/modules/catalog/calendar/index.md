#

<link rel="stylesheet" href="/static/custom.css">

<div class="header">
  <div class="inner">
    <img src="../../../images/modules/calendar/calendar3.svg" alt="Calendar Icon" style="width: 80px;">
    <div>
      <h1>Calendar</h1>
      <p>Promote events and keep your audience connected with a dynamic calendar.</p>
    </div>
  </div>
  <a href="https://solodev-marketplace.s3.us-east-1.amazonaws.com/modules/calendar/latest.zip" rel="noopener noreferrer" target="_blank" class="btn-blue-lg"><span><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16" width="20" height="20" fill="#fff"><path d="M2.75 14A1.75 1.75 0 0 1 1 12.25v-2.5a.75.75 0 0 1 1.5 0v2.5c0 .138.112.25.25.25h10.5a.25.25 0 0 0 .25-.25v-2.5a.75.75 0 0 1 1.5 0v2.5A1.75 1.75 0 0 1 13.25 14Z"></path><path d="M7.25 7.689V2a.75.75 0 0 1 1.5 0v5.689l1.97-1.969a.749.749 0 1 1 1.06 1.06l-3.25 3.25a.749.749 0 0 1-1.06 0L4.22 6.78a.749.749 0 1 1 1.06-1.06l1.97 1.969Z"></path></svg></span>DOWNLOAD</a>
</div>

The Solodev Calendar Module makes it simple to schedule, organize, and showcase upcoming events on your website. Publish details with rich descriptions, add categories, and ensure your community never misses an important date.

- **Create and manage events with ease** – Schedule events quickly with automated publishing. Add details, descriptions, and categories through an intuitive editor.

- **Fully customizable organization and display** – Control how events appear, from categories to layouts. Tailor the calendar to highlight different types of activities and make them easy to find.

- **Keep your audience engaged and informed** – Share everything from community meetups to major announcements. Ensure visitors stay connected with your brand and up-to-date on what’s next.

## Prerequisites

- Have a [Solodev CMS](/quickstart).
- Have a [Website](/websites/add-website/).

!!!Note: 
We use Bootstrap 5 in our packages. You can update your code to match your own framework, styles, or preferences as needed.
!!!

## Step-by-Step Setup Guide

These steps will guide you through the process of installing the Calendar Module and adding it to your page.

{% tabs %}

{% tab title="Step 1: Install the Calendar Module" %}

1. Navigate to Modules
<ul style="padding-left: 50px;">
  <li>In your CMS dashboard, click <strong>Modules</strong> in the left navigation menu</li>
  <li>Click the <strong>Add Module</strong> button</li>
</ul>

2. [Add the module](/modules/add-module/)
<ul style="padding-left: 50px;">
  <li>Give your calendar module a name</li>
  <li>Select the Calendar Module from the Module Picker</li>
  <li>Click <span class="text-blue">Submit</span>.</li>
</ul>

<p><img src="../../../images/modules/calendar/add-calendar.png" alt="Add Calendar" style="width: 60%;" class="border"></p>

{% endtab %}

{% tab title="Step 2: Add Calendar to the index page" %}

For this tutorial, we'll create a calendar folder under **www**. You can add the calendar to any section you prefer.

1. From **Modules**, click the back arrow

2. In your CMS dashboard, click **Websites** in the left navigation menu and click your website

3. Navigate to **www**
<ul style="padding-left: 50px;">
  <li>In <strong>Websites</strong>, click <strong>www</strong> in the left tree</li>
  <li>Click the <strong>+ Add</strong> button and select <strong>Add Folder</strong></li>
</ul>

4. [Add the folder](/websites/folder-overview/add-folder/)
<ul style="padding-left: 50px;">
  <li>Name your folder <code>calendar</code> and give it the title <strong>Calendar</strong></li>
  <li>Click <span class="text-blue">Submit</span>.</li>
</ul>

5. In the calendar folder, [create a page](/websites/add-page/) called `index.stml`. Give your page a Title, and select a Template (optional).

6. In the `index.stml`, find the vertical icon rail on the left edge of the page canvas. Module is the fourth icon from the top. Drag it onto an empty region of the canvas.

<img src="../../../Images/modules/add-module-drag-and-drop.png" alt="Drag and drop modules" class="border mb-4">

7. Search and select the calendar module. Click **Choose**. This will insert the calendar module into the page.

8. Click **Publish** to make the page live.

<!-- <img src="../../../Images/modules/calendar/calendar-page.jpg" alt="Calendar List Page" class="border mb-4"> -->

{% endtab %}

{% tab title="Step 3: Add Calendar to the detail page" %}

1. In the calendar folder, [create a page](/websites/add-page/) called `detail.stml`. Give your page a Title, and select a Template (optional).

2. In the `detail.stml`, find the vertical icon rail on the left edge of the page canvas. Module is the fourth icon from the top. Drag it onto an empty region of the canvas.

<img src="../../../Images/modules/add-module-drag-and-drop.png" alt="Drag and drop modules" class="border mb-4">

3. Search and select the calendar module. Click **Choose**. This will insert the calendar module into the page.

4. Click **Publish**.

!!!warning Note:
Newer CMS versions already include a detail file in the Calendar module. If yours does, skip to step 7.
!!!

5. On your computer, create a file named `calendar-detail.tpl` and add the code below.

```html calendar-detail.tpl
<div class="container">
  [entry]
    <article class="row justify-content-between mt-3">
      <div class="col-md-7">
        <h2 class="border-bottom border-primary border-2 mt-2">Upcoming events</h2>
        <div class="mt-4 pe-7">
          <p>{{calendar_info}}</p>
        </div>
      
        <h3>Dates</h3>
        <p>[print_date format="M. d, Y" timestamp="{{start_time}}"] <br>[print_date format="g:i a" timestamp="{{start_time}}"]</p>
      
        <h3>Location</h3>
        <p>{{calendar_address}} {{calendar_address_suite}} <br> {{calendar_address_city}}, {{calendar_address_state}} {{calendar_address_zip_code}}</p>
      </div>
      <div class="col-md-4">
        <img src="/_/images/logo.jpg" alt="Logo" class="img-fluid">
      </div>
    </article>
  [/entry]
</div>
```

<!-- {{{event_title}}} -->

6. Add the detail to the module:
<ul style="padding-left: 50px;">
  <li>In your Module, click <strong>Modify</strong></li>
  <li>Under <strong>Websites Properties</strong>
    <ul style="padding-left: 50px;">
      <li>Click <strong>Upload Display Template</strong> and upload <code>calendar-detail.tpl</code></li>
    </ul>
  </li>
  <li>Click <span class="text-blue">Submit</span></li>
</ul>

7. To generate calendar entry paths, map your **Module** to your page:
<ul style="padding-left: 50px;">
  <li>In your Module, click <strong>Modify</strong></li>
  <li>Under <strong>Websites Properties</strong>
    <ul style="padding-left: 50px;">
      <li>For <strong>Detail Page Template</strong>, select your detail page (<code>detail.stml</code>)</li>
      <li>For <strong>Detail Folder Location</strong>, select the folder where your detail page is located (<code>calendar</code>)</li>
    </ul>
  </li>
  <li>Under <strong>Advanced</strong>, check <strong>Refresh routes and cache in background (on Submit)</strong> to generate routes for existing entries</li>
  <li>Click <span class="text-blue">Submit</span></li>
</ul>

8. Go to your website, refresh the calendar page, and click on an entry.

<!-- <img src="../../../Images/modules/calendar/calendar-page.jpg" alt="Calendar" style="width: 90%; margin-bottom: 20px;"> -->

{% endtab %}

{% endtabs %}

## Support

Support for Calendar Module is handled directly through Solodev's global help desk. For more information regarding support queries, go to [www.solodev.com](https://www.solodev.com/).

!!!Note:
To learn more about shortcodes and how they work, visit our [shortcodes](/shortcodes) documentation.
!!!

<style>
  .dark .pluggable .rounded-t a.text-gray-500 {
    color: #fff;
  }
</style>