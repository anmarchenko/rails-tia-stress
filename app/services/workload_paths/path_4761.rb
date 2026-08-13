# frozen_string_literal: true

module WorkloadPaths
  class Path4761
    INDEX = 4761
    MODEL_OFFSETS = [47, 160, 144, 155, 36, 154, 181, 188, 162, 1].freeze
    SALT = 76796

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
