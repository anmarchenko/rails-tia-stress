# frozen_string_literal: true

module WorkloadPaths
  class Path5856
    INDEX = 5856
    MODEL_OFFSETS = [144, 40, 55, 94, 150, 63, 35, 1, 43].freeze
    SALT = 76651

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
