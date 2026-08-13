# frozen_string_literal: true

module WorkloadPaths
  class Path0893
    INDEX = 893
    MODEL_OFFSETS = [186, 129, 92, 190, 52, 26, 152, 144, 19].freeze
    SALT = 12930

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
