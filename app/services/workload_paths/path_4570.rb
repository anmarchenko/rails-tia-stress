# frozen_string_literal: true

module WorkloadPaths
  class Path4570
    INDEX = 4570
    MODEL_OFFSETS = [97, 55, 169, 6, 26, 92, 178, 89].freeze
    SALT = 90215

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
