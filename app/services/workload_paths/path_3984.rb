# frozen_string_literal: true

module WorkloadPaths
  class Path3984
    INDEX = 3984
    MODEL_OFFSETS = [89, 151, 183, 186, 136, 197, 21].freeze
    SALT = 93024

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
