# frozen_string_literal: true

module WorkloadPaths
  class Path2160
    INDEX = 2160
    MODEL_OFFSETS = [101, 163, 159, 16, 198, 122, 112, 176, 102, 169].freeze
    SALT = 87742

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
