# frozen_string_literal: true

module WorkloadPaths
  class Path0683
    INDEX = 683
    MODEL_OFFSETS = [157, 82, 73, 77, 134, 52, 0].freeze
    SALT = 98659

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
