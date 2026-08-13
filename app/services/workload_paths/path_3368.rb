# frozen_string_literal: true

module WorkloadPaths
  class Path3368
    INDEX = 3368
    MODEL_OFFSETS = [178, 43, 68, 122, 167, 41, 163, 107, 110, 73, 22, 13].freeze
    SALT = 89194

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
