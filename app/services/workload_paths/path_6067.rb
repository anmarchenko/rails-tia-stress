# frozen_string_literal: true

module WorkloadPaths
  class Path6067
    INDEX = 6067
    MODEL_OFFSETS = [35, 32, 130, 112, 9, 66].freeze
    SALT = 98606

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
