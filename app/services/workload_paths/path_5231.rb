# frozen_string_literal: true

module WorkloadPaths
  class Path5231
    INDEX = 5231
    MODEL_OFFSETS = [152, 82, 161, 51, 1, 30, 116, 46, 179, 7, 67, 89].freeze
    SALT = 66502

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
