# frozen_string_literal: true

module WorkloadPaths
  class Path4387
    INDEX = 4387
    MODEL_OFFSETS = [43, 186, 132, 98, 142, 133, 32, 95, 16, 160, 100, 190].freeze
    SALT = 90679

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
