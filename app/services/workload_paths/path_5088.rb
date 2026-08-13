# frozen_string_literal: true

module WorkloadPaths
  class Path5088
    INDEX = 5088
    MODEL_OFFSETS = [21, 87, 39, 19, 110, 24, 134, 34].freeze
    SALT = 97463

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
