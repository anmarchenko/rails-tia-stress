# frozen_string_literal: true

module WorkloadPaths
  class Path4856
    INDEX = 4856
    MODEL_OFFSETS = [133, 55, 67, 82, 81, 177, 143, 91, 157, 121].freeze
    SALT = 38899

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
