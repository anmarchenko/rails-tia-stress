# frozen_string_literal: true

module WorkloadPaths
  class Path4173
    INDEX = 4173
    MODEL_OFFSETS = [194, 118, 48, 172, 57, 45, 128, 187, 178, 46].freeze
    SALT = 98009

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
