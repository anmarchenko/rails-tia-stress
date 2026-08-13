# frozen_string_literal: true

module WorkloadPaths
  class Path5438
    INDEX = 5438
    MODEL_OFFSETS = [37, 99, 31, 5, 87, 65, 115].freeze
    SALT = 33111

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
