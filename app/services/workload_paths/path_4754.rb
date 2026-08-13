# frozen_string_literal: true

module WorkloadPaths
  class Path4754
    INDEX = 4754
    MODEL_OFFSETS = [160, 153, 116, 178, 44, 73, 90].freeze
    SALT = 25798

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
