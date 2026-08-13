# frozen_string_literal: true

module WorkloadPaths
  class Path0928
    INDEX = 928
    MODEL_OFFSETS = [52, 127, 13, 156].freeze
    SALT = 39703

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
