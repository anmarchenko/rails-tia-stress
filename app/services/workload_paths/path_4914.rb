# frozen_string_literal: true

module WorkloadPaths
  class Path4914
    INDEX = 4914
    MODEL_OFFSETS = [192, 113, 66, 87, 101, 21, 197].freeze
    SALT = 87745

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
