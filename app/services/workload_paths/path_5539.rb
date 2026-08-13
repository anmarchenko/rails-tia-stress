# frozen_string_literal: true

module WorkloadPaths
  class Path5539
    INDEX = 5539
    MODEL_OFFSETS = [147, 47, 65, 61, 36, 117, 191, 102, 188, 99, 71, 138].freeze
    SALT = 17730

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
