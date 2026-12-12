class IntroController < ApplicationController
  def company
    @controller_name = t(:submenu_intro1)
    @title = t(:submenu_intro1)
  end

  def service
    @controller_name = t(:submenu_intro2)
    @title = t(:submenu_intro2)

    @product_categories = ProductCategory.visible
  end

  def program
    @controller_name = t(:submenu_intro3)
    @title = t(:submenu_intro3)
  end
end
