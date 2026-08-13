# frozen_string_literal: true

module WorkloadPaths
  class Path4944
    INDEX = 4944
    MODEL_OFFSETS = [143, 66, 89, 103, 122].freeze
    SALT = 76585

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
