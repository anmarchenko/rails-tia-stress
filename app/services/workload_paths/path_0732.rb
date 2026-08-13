# frozen_string_literal: true

module WorkloadPaths
  class Path0732
    INDEX = 732
    MODEL_OFFSETS = [48, 181, 131, 9, 132, 96, 159].freeze
    SALT = 36649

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
