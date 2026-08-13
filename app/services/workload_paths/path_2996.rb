# frozen_string_literal: true

module WorkloadPaths
  class Path2996
    INDEX = 2996
    MODEL_OFFSETS = [128, 137, 46, 106, 3, 76, 195, 97, 13, 9, 22].freeze
    SALT = 86322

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
