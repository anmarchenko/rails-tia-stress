# frozen_string_literal: true

module WorkloadPaths
  class Path5429
    INDEX = 5429
    MODEL_OFFSETS = [198, 16, 152, 8, 34, 100, 192, 137, 190, 28, 20, 62].freeze
    SALT = 71300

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
