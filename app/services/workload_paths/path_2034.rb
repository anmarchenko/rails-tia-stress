# frozen_string_literal: true

module WorkloadPaths
  class Path2034
    INDEX = 2034
    MODEL_OFFSETS = [109, 78, 58, 114, 137, 11, 176, 106, 33, 141, 107, 161].freeze
    SALT = 80011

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
