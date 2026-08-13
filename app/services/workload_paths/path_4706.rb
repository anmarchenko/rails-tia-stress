# frozen_string_literal: true

module WorkloadPaths
  class Path4706
    INDEX = 4706
    MODEL_OFFSETS = [145, 190, 105, 121, 148, 4, 2, 14, 185, 137].freeze
    SALT = 36524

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
