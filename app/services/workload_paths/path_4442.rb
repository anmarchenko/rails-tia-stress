# frozen_string_literal: true

module WorkloadPaths
  class Path4442
    INDEX = 4442
    MODEL_OFFSETS = [184, 126, 19, 41, 112, 198].freeze
    SALT = 56503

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
