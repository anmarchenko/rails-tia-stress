# frozen_string_literal: true

module WorkloadPaths
  class Path0317
    INDEX = 317
    MODEL_OFFSETS = [116, 26, 164, 71, 182].freeze
    SALT = 65979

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
