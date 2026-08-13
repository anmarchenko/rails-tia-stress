# frozen_string_literal: true

module WorkloadPaths
  class Path5793
    INDEX = 5793
    MODEL_OFFSETS = [27, 164, 129, 49, 112, 192, 181, 136, 93, 169, 178, 77].freeze
    SALT = 98955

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
