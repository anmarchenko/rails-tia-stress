# frozen_string_literal: true

module WorkloadPaths
  class Path4578
    INDEX = 4578
    MODEL_OFFSETS = [69, 61, 186, 177].freeze
    SALT = 10038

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
