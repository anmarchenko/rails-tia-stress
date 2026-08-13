# frozen_string_literal: true

module WorkloadPaths
  class Path4443
    INDEX = 4443
    MODEL_OFFSETS = [37, 173, 162, 42, 122, 150, 157, 175, 165, 133, 35].freeze
    SALT = 43346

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
