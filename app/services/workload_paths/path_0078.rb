# frozen_string_literal: true

module WorkloadPaths
  class Path0078
    INDEX = 78
    MODEL_OFFSETS = [62, 39, 172, 18, 72, 164, 128, 32, 77, 11, 93, 184].freeze
    SALT = 93154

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
