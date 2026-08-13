# frozen_string_literal: true

module WorkloadPaths
  class Path2295
    INDEX = 2295
    MODEL_OFFSETS = [137, 27, 182, 65, 94].freeze
    SALT = 46872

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
