# frozen_string_literal: true

module WorkloadPaths
  class Path6667
    INDEX = 6667
    MODEL_OFFSETS = [34, 148, 152, 66, 39, 169, 196, 83, 56, 98].freeze
    SALT = 20539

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
