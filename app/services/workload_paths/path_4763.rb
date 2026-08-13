# frozen_string_literal: true

module WorkloadPaths
  class Path4763
    INDEX = 4763
    MODEL_OFFSETS = [108, 162, 145, 192, 175].freeze
    SALT = 92664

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
