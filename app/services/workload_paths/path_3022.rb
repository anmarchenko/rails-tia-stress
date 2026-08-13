# frozen_string_literal: true

module WorkloadPaths
  class Path3022
    INDEX = 3022
    MODEL_OFFSETS = [188, 21, 15, 184, 169, 5, 87].freeze
    SALT = 50343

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
