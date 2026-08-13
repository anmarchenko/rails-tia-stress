# frozen_string_literal: true

module WorkloadPaths
  class Path2741
    INDEX = 2741
    MODEL_OFFSETS = [186, 110, 159, 140, 176, 92, 10, 44].freeze
    SALT = 32448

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
