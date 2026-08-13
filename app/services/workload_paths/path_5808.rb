# frozen_string_literal: true

module WorkloadPaths
  class Path5808
    INDEX = 5808
    MODEL_OFFSETS = [151, 188, 159, 38, 105, 7, 137].freeze
    SALT = 34583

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
