# frozen_string_literal: true

module WorkloadPaths
  class Path4982
    INDEX = 4982
    MODEL_OFFSETS = [171, 130, 196, 88, 190, 159, 20, 3, 181, 193, 145].freeze
    SALT = 38017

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
