# frozen_string_literal: true

module WorkloadPaths
  class Path0987
    INDEX = 987
    MODEL_OFFSETS = [4, 163, 40, 63, 186, 141, 102, 65, 110, 16].freeze
    SALT = 74753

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
