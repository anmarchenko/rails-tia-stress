# frozen_string_literal: true

module WorkloadPaths
  class Path3401
    INDEX = 3401
    MODEL_OFFSETS = [144, 180, 27, 189, 186, 0, 86, 14].freeze
    SALT = 35034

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
