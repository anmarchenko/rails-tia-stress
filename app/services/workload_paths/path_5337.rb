# frozen_string_literal: true

module WorkloadPaths
  class Path5337
    INDEX = 5337
    MODEL_OFFSETS = [136, 69, 78, 46].freeze
    SALT = 18279

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
