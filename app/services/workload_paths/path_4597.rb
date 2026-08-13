# frozen_string_literal: true

module WorkloadPaths
  class Path4597
    INDEX = 4597
    MODEL_OFFSETS = [196, 16, 148, 154, 175, 9, 192].freeze
    SALT = 96159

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
