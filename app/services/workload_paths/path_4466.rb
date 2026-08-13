# frozen_string_literal: true

module WorkloadPaths
  class Path4466
    INDEX = 4466
    MODEL_OFFSETS = [64, 20, 1, 108, 32, 3, 174, 148, 61, 154, 159, 65].freeze
    SALT = 87196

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
