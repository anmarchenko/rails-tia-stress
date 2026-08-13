# frozen_string_literal: true

module WorkloadPaths
  class Path0023
    INDEX = 23
    MODEL_OFFSETS = [146, 38, 9, 22, 184, 185, 132].freeze
    SALT = 53984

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
