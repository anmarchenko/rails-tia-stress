# frozen_string_literal: true

module WorkloadPaths
  class Path6586
    INDEX = 6586
    MODEL_OFFSETS = [157, 154, 144, 3, 173, 71, 23, 29, 62, 197, 185, 54].freeze
    SALT = 46566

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
