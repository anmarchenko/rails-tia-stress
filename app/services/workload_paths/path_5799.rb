# frozen_string_literal: true

module WorkloadPaths
  class Path5799
    INDEX = 5799
    MODEL_OFFSETS = [55, 198, 96].freeze
    SALT = 12230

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
