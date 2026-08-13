# frozen_string_literal: true

module WorkloadPaths
  class Path4765
    INDEX = 4765
    MODEL_OFFSETS = [192, 92, 32, 160, 164].freeze
    SALT = 62839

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
