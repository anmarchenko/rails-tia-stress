# frozen_string_literal: true

module WorkloadPaths
  class Path5756
    INDEX = 5756
    MODEL_OFFSETS = [130, 16, 21, 38, 155, 125, 142, 119, 167].freeze
    SALT = 17729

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
