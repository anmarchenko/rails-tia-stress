# frozen_string_literal: true

module WorkloadPaths
  class Path0974
    INDEX = 974
    MODEL_OFFSETS = [138, 21, 103, 155, 173, 163, 0, 129, 62, 100, 139].freeze
    SALT = 84061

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
