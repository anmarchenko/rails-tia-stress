# frozen_string_literal: true

module WorkloadPaths
  class Path6502
    INDEX = 6502
    MODEL_OFFSETS = [69, 84, 92, 101].freeze
    SALT = 56227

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
