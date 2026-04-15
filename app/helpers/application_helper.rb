module ApplicationHelper
  def devise_title_class
    "text-2xl font-semibold tracking-tight text-gray-900"
  end

  def devise_label_class
    "block text-sm/6 font-medium text-gray-900"
  end

  def devise_input_class
    "block w-full rounded-md bg-white px-3 py-2 text-base text-gray-900 outline-1 -outline-offset-1 outline-gray-300 placeholder:text-gray-400 focus:outline-2 focus:-outline-offset-2 focus:outline-indigo-600 sm:text-sm/6"
  end

  def devise_hint_class
    "mt-1 text-sm text-gray-500"
  end

  def devise_form_class
    "mt-8 space-y-6"
  end

  def devise_primary_button_class
    "flex w-full cursor-pointer justify-center rounded-md bg-indigo-600 px-3 py-2 text-sm font-semibold text-white shadow-sm hover:bg-indigo-500 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-indigo-600"
  end

  def devise_links_footer_class
    "mt-8 border-t border-gray-200 pt-6 text-sm leading-6 text-gray-600 [&_a]:font-semibold [&_a]:text-indigo-600 [&_a]:no-underline [&_a]:transition-colors [&_a]:hover:text-indigo-500 [&_a]:hover:underline [&_button]:mt-3 [&_button]:w-full [&_button]:cursor-pointer [&_button]:rounded-md [&_button]:border-0 [&_button]:bg-white [&_button]:px-3 [&_button]:py-2 [&_button]:text-sm [&_button]:font-semibold [&_button]:text-gray-900 [&_button]:shadow-sm [&_button]:ring-1 [&_button]:ring-inset [&_button]:ring-gray-300 [&_button]:hover:bg-gray-50"
  end

  def devise_section_heading_class
    "text-lg font-semibold text-gray-900"
  end

  def devise_danger_button_class
    "inline-flex cursor-pointer justify-center rounded-md bg-white px-3 py-2 text-sm font-semibold text-red-600 shadow-sm ring-1 ring-inset ring-red-200 hover:bg-red-50"
  end

  def devise_text_link_class
    "text-sm font-semibold text-indigo-600 hover:text-indigo-500"
  end
end
