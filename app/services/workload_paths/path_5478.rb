# frozen_string_literal: true

module WorkloadPaths
  class Path5478
    INDEX = 5478
    MODEL_OFFSETS = [87, 180, 88, 175, 77, 53, 199, 4, 166, 156].freeze
    SALT = 15962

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
